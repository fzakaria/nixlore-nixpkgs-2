From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix NixOS cross-compilation SD Image
Date: Sat, 02 Jan 2021 09:25:51 +0000
Message-ID: <108173.r560627943@nixpkgs.nixlore.dev>
In-Reply-To: <108173@nixpkgs.nixlore.dev>
References: <108173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108173#pullrequestreview-560627943
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Didn't test on armv7l but this is a trivial change and should remove the gobject-introspection dependency from the base image.

Probably doesn't even need to go to staging-next, this causes 0 rebuilds on non-cross platforms.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
