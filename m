From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ndk: init at 2.12.6
Date: Fri, 03 Feb 2023 08:36:35 +0000
Message-ID: <214122.c1415353263@nixpkgs.nixlore.dev>
In-Reply-To: <214122@nixpkgs.nixlore.dev>
References: <214122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214122#issuecomment-1415353263
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another error jumps out...
`note: ld: framework not found Foundation`
If you don't have access to a darwin machine, another choice would be simply setting
`platforms = platforms.linux` (Edit: forgotten that s)
And throw darwin support away. We can always add that later.
