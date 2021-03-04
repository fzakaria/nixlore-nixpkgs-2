From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The option `services.httpd.adminAddr' is used but not defined.
Date: Thu, 04 Mar 2021 12:23:38 +0000
Message-ID: <115066.c790579955@nixpkgs.nixlore.dev>
In-Reply-To: <115066@nixpkgs.nixlore.dev>
References: <115066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115066#issuecomment-790579955
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected afaik. You need to set the specified attribute. You can just set it to "root@localhost" or so.
