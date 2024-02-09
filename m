From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Fri, 09 Feb 2024 22:40:40 +0000
Message-ID: <248972.c1936697961@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1936697961
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (although the sudden password prompt & being denied access was very confusing until I read up on the changelog)

That is not the intended behavior. It is supposed to auto-login for existing users that puts one into Admin mode right away. (Tested working) There is a default password and changing it is optional. 

Does the Web UI also display this behavior for you, or just the Desktop App?
