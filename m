From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmakeFlags cannot parse spaces
Date: Wed, 11 Sep 2024 17:59:36 +0000
Message-ID: <114044.c2344336911@nixpkgs.nixlore.dev>
In-Reply-To: <114044@nixpkgs.nixlore.dev>
References: <114044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114044#issuecomment-2344336911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 34a2b7ae9f77ca1c39b871b1165c0aec44928227 the cmake setup hooks support spaces in `cmakeFlags` etc., if you set `__structuredAttrs = true;`.
