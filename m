From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 2.7 -> 2.8
Date: Wed, 17 Jun 2020 23:12:43 +0000
Message-ID: <90351.c645673377@nixpkgs.nixlore.dev>
In-Reply-To: <90351@nixpkgs.nixlore.dev>
References: <90351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90351#issuecomment-645673377
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapping isn't going to compose with module imports, seems like we should be patching the source to ensure that the correct behavior happens
