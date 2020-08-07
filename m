From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: Update 11 and 14 per July 2020 CPU
Date: Fri, 07 Aug 2020 00:01:52 +0000
Message-ID: <94029.c670248960@nixpkgs.nixlore.dev>
In-Reply-To: <94029@nixpkgs.nixlore.dev>
References: <94029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94029#issuecomment-670248960
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in particular we arrived at different checksums since I used the `-ga` release while #94528 used the `+10` release.  But I pulled down both tarballs, and the contents are identical, they just contain different top-level directories.

So, I'll rebase this to include only the update to 14.
