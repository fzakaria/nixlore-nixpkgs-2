From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] USE_SYSTEM_PYBIND11 instead of USE_SYSTEM_BIND11 in torch
Date: Tue, 22 Aug 2023 00:45:25 +0000
Message-ID: <250632.c1687248495@nixpkgs.nixlore.dev>
In-Reply-To: <250632@nixpkgs.nixlore.dev>
References: <250632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250632#issuecomment-1687248495
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM
> 
> is there a test we could write for this to avoid regressing on this in the future?

Not sure about the this particular issue. It wasn't a problem until I had to add `pybind11` to my environment, but adding a test for such a combination seems too specific.
