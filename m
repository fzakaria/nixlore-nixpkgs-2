From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange undefined symbol error under unknown circumstances
Date: Wed, 07 Sep 2022 20:37:57 +0000
Message-ID: <96654.c1239846954@nixpkgs.nixlore.dev>
In-Reply-To: <96654@nixpkgs.nixlore.dev>
References: <96654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96654#issuecomment-1239846954
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for creating this issue. It has been tremendously useful for me today.
Closing for now as there is not much we can do. Except maybe being more restrictive when stripping "strange" binaries like cross compiled ones and cross compilers ? Yet, stripping is intended to be aggressive to avoid unnecessary runtime dependencies.

Feel free to reopen with ideas on how to move forward.
