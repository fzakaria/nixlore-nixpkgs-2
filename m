From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Localtime service is failing
Date: Tue, 25 Mar 2025 09:16:58 +0000
Message-ID: <177792.c2750600185@nixpkgs.nixlore.dev>
In-Reply-To: <177792@nixpkgs.nixlore.dev>
References: <177792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177792#issuecomment-2750600185
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first not, because I saw the module already defines its own geoclue service. But I tried both ways. With 'services.geoclue2.enable= true' the error is gone and the service doesn't crash anymore, but it also doesn't update my timezone.
