From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 11.2.1 -> 12.0.3
Date: Tue, 23 Jun 2020 02:33:41 +0000
Message-ID: <91298.c647869919@nixpkgs.nixlore.dev>
In-Reply-To: <91298@nixpkgs.nixlore.dev>
References: <91298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91298#issuecomment-647869919
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was caused by a recent rust platform update in nixpkgs. #82342 seems like a really good candidate. Updating my channel to the latest caused 11.2.1 to stop supporting output formats as well.
