From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sat, 13 Jan 2024 12:42:54 +0000
Message-ID: <199705.c1890443704@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1890443704
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we make `users.solitaryByDefault` an internal/hidden option, or make it public and document that users can have the latest stateVersion but still get the common "users" group by setting `users.solitaryByDefault = false`?

I don't think we have opt-out for other NixOS options that change behaviour with stateVersion updates, so I guess it's odd to introduce one now.
