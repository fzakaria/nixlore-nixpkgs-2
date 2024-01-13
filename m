From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism: thinks assests location is read-only filesystem
Date: Sat, 13 Jan 2024 19:46:05 +0000
Message-ID: <218061.c1890750695@nixpkgs.nixlore.dev>
In-Reply-To: <218061@nixpkgs.nixlore.dev>
References: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061#issuecomment-1890750695
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katyo I remembered:
`sudo nsenter -t 467850 -m -S 64600 -G 64600 --wdns=/var/lib/photoprism /var/lib/photoprism/photoprism-manage faces reset`
