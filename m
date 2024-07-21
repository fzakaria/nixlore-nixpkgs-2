From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Sun, 21 Jul 2024 11:53:57 +0000
Message-ID: <249364.c2241582254@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2241582254
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My draft PR #328890 may resolve this issue. It uses the `security.wrappers` framework mentioned by @SkyWriter above together with an injection that ensures that forks that espanso creates of itself pickup the capability-enabled wrapper.
