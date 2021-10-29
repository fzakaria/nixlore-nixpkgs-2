From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certbot-dns-google: init at 1.20.0
Date: Fri, 29 Oct 2021 18:36:46 +0000
Message-ID: <142574.c954964934@nixpkgs.nixlore.dev>
In-Reply-To: <142574@nixpkgs.nixlore.dev>
References: <142574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142574#issuecomment-954964934
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 addressed most of your comments, and applied some of that to the other certbot plugins in nixpkgs to keep it consistent. Also rebased off of master - however, now it seems to be broken on Darwin (perhaps related to #137678?), at least when I try locally. I'm currently building it on a linux amd64 env
