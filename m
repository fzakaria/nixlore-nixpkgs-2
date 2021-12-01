From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2021-11-25
Date: Wed, 01 Dec 2021 07:40:27 +0000
Message-ID: <147426.c983371548@nixpkgs.nixlore.dev>
In-Reply-To: <147426@nixpkgs.nixlore.dev>
References: <147426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147426#issuecomment-983371548
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that `matplotlib` is missing [`packaging`](https://github.com/matplotlib/matplotlib/blob/v3.5.0/setup.py) which became a requirement in 3.5.0.

Do we want to fix that here or later?
