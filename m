From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Wed, 01 Feb 2023 06:55:08 +0000
Message-ID: <211231.c1411550700@nixpkgs.nixlore.dev>
In-Reply-To: <211231@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#issuecomment-1411550700
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I went with a double wrapper here is mostly to avoid rebuilding poetry itself, which is not _particularly_ slow but also kinda slow.
