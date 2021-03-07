From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 14:40:14 +0000
Message-ID: <114881.c792289631@nixpkgs.nixlore.dev>
In-Reply-To: <114881@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#issuecomment-792289631
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up: with a single user installation, the store is actually readwrite, and python likes to corrupt the store by compiling pyc files inside it. This can cause strange side effects.
