From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Wed, 04 Oct 2023 08:49:31 +0000
Message-ID: <121711.c1746422515@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-1746422515
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When running inkscape with textext from the nixpkgs of the pr, the textext window does not open for me and no error message is logged into the terminal :(

Yes, that confirms what I saw. I looked into it slightly but saw nothing obvious. Let's first update to 1.9.0, which requires #245431
