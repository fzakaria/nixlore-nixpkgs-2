From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Sat, 05 Aug 2023 05:33:06 +0000
Message-ID: <229265.c1666397965@nixpkgs.nixlore.dev>
In-Reply-To: <229265@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#issuecomment-1666397965
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no for build deps in the output

Should I add a `disallowedReferences` to ensure that none leak into the output in the future?
