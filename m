From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox: No module named 'gi'
Date: Thu, 06 Jul 2023 03:08:42 +0000
Message-ID: <235345.c1622894351@nixpkgs.nixlore.dev>
In-Reply-To: <235345@nixpkgs.nixlore.dev>
References: <235345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235345#issuecomment-1622894351
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AlexChalk I note you are not using the home manager module, i.e. `dropbox.service.enable = true;` - wonder if this is why it works for you...
