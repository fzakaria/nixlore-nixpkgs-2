From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 21.3.x resulting in flickering on Intel GPUs
Date: Thu, 17 Feb 2022 19:48:06 +0000
Message-ID: <153377.c1043355319@nixpkgs.nixlore.dev>
In-Reply-To: <153377@nixpkgs.nixlore.dev>
References: <153377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153377#issuecomment-1043355319
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this wasn't closed automatically once https://github.com/NixOS/nixpkgs/pull/154926 landed in master. Should be fixed now. And upstream merged the required patches in the meantime (s. note in https://github.com/NixOS/nixpkgs/pull/160494).

And thanks for testing the fix @magnetophon and @phenax! :)
