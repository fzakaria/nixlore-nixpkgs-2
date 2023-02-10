From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: init
Date: Fri, 10 Feb 2023 14:47:55 +0000
Message-ID: <214396.c1425910106@nixpkgs.nixlore.dev>
In-Reply-To: <214396@nixpkgs.nixlore.dev>
References: <214396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214396#issuecomment-1425910106
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the config option to be a simpler attrset that is then converted to the config format systemd-repart expects via the ini generator. 

I'm least sure about `environment.etc` but I don't currently see a better way. If you know one, please let me know!
