From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: fix compilation on cross-compiled musl
Date: Fri, 13 Oct 2023 14:58:09 +0000
Message-ID: <260675.c1761661988@nixpkgs.nixlore.dev>
In-Reply-To: <260675@nixpkgs.nixlore.dev>
References: <260675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260675#issuecomment-1761661988
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardeningDisable = [ "fortify" ];` would probably also be fine
