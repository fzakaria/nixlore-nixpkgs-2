From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 19 Jun 2023 20:17:27 +0000
Message-ID: <225401.c1597713283@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1597713283
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Total PHP noob here: is there a reason why this builder invokes composer with `--no-plugins`? For Symfony projects it looks like this is causing `autoload_runtime.php` to not get generated. https://symfony.com/doc/current/components/runtime.html#:~:text=createFromGlobals())%2D%3Esend()).-,If%20you%20use%20the%20Composer,-%2D%2Dno%2Dplugins%20option
