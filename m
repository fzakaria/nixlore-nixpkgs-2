From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix build with clang 16
Date: Sat, 14 Oct 2023 14:43:28 +0000
Message-ID: <259300.r1678153719@nixpkgs.nixlore.dev>
In-Reply-To: <259300@nixpkgs.nixlore.dev>
References: <259300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259300#pullrequestreview-1678153719
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

The lack of failure on x86_64-linux without these fixes is due to [libstdc++ opting to implement those classes for ABI stability](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=91260) apparently.

Reviewed-by: toonn <toonn@users.noreply.github.com>
