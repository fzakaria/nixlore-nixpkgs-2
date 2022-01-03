From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.minio: init at 1.2.0
Date: Mon, 03 Jan 2022 05:31:06 +0000
Message-ID: <153296.c1003880076@nixpkgs.nixlore.dev>
In-Reply-To: <153296@nixpkgs.nixlore.dev>
References: <153296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153296#issuecomment-1003880076
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure isn't fixable without patching but that isn't easy with generic terraform derivation, simpler to move it out of the json. We can't mark it as broken either unless we add `meta.broken` as a field to the generic one.

@zimbatm Thoughts?
