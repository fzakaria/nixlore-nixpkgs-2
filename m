From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 22 Jan 2025 16:46:58 +0000
Message-ID: <234651.c2607751275@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2607751275
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this does not do anything that would replace `overridePythonAttrs`?

This PR alone does not. Replacing `overridePythonAttrs` with `overrideAttrs` involves a lot of work, some part of it would also make it easier to convert to `extendMkDerivation`.
