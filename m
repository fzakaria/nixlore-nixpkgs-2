From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 97: nextcloud-19.0.4: 2 advisories [8.1]
Date: Thu, 10 Dec 2020 19:51:08 +0000
Message-ID: <106212.c742756986@nixpkgs.nixlore.dev>
In-Reply-To: <106212@nixpkgs.nixlore.dev>
References: <106212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106212#issuecomment-742756986
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, apparently I'm not the only one who was a bit confused by their way of handling these issues: https://help.nextcloud.com/t/fixes-for-cve-2020-8259-cve-2020-8152-in-nextcloud-18-19/98289 :D 

Will file an update PR now. Since https://nvd.nist.gov/vuln/detail/CVE-2020-8259 is rated as "High" (in contrast to their website where the impact is rated as "Low") and I just checked that the affected encryption feature actually works on NixOS, I guess I'll mark v19 as insecure.
