From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImageExifTool: apply fix for CVE-2021-22204
Date: Mon, 03 May 2021 06:20:12 +0000
Message-ID: <121566.c831047791@nixpkgs.nixlore.dev>
In-Reply-To: <121566@nixpkgs.nixlore.dev>
References: <121566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121566#issuecomment-831047791
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this fix should be backported, How far back should this be backported to? Just the current stable release?

Yes this needs to be ported to 20.09. Since this vulnerability could enable RCE in for instance web apps using it, I wouldn't be opposed to having it backported to 20.03 as well.
