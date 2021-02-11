From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Thu, 11 Feb 2021 11:01:59 +0000
Message-ID: <108511.c777365820@nixpkgs.nixlore.dev>
In-Reply-To: <108511@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#issuecomment-777365820
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not required and breaks overriding in certain cases. lua5 should never be null and give you a some other warning that it is marked as broken, insecure or does not work on your platform.

Oh, you are right. I've removed that.
