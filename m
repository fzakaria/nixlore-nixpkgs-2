From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Sun, 05 Mar 2023 15:14:17 +0000
Message-ID: <215316.c1455119216@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1455119216
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124  Sounds good. Though since the transmission 3 is temporary, I would not bother making the expression generic and just clone it, it will be much cleaner that way. Also there is some opportunity for removing the third-party dependencies, see https://github.com/jtojnar/nixpkgs/commits/transmission
