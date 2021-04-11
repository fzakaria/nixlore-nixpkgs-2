From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has issues with performace on btrfs filesystem.
Date: Sun, 11 Apr 2021 12:10:27 +0000
Message-ID: <119100.c817297185@nixpkgs.nixlore.dev>
In-Reply-To: <119100@nixpkgs.nixlore.dev>
References: <119100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119100#issuecomment-817297185
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use btrfs. It works fine but some files do get heavily fragmented overtime, such as sqlite databases and the systemd journal. I have a systemd timer which runs a btrfs defrag on such files. The job runs about 10 minutes after booting and it keeps fragmentation under control. With an SSD fragmentation isn't as big of an issue, in my experience. But, it does consume metadata, thus I still use the aforementioned defrag job.
