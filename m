From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser fails to start with webkit backend
Date: Thu, 16 Jul 2020 18:58:19 +0000
Message-ID: <93273.c659606595@nixpkgs.nixlore.dev>
In-Reply-To: <93273@nixpkgs.nixlore.dev>
References: <93273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93273#issuecomment-659606595
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get the original import error on starting qutebrowser, when I have `withWebEngineDefault` set to `false`.  Maybe https://github.com/con-f-use/nixpkgs/commit/0e0960f5c30898448a402e6d3ffe1f86ca9a9ffe was the right solution after all, because that at least worked.
