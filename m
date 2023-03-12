From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Sun, 12 Mar 2023 19:34:51 +0000
Message-ID: <207766.c1465281270@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1465281270
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source-built electron binaries will also need gtk/gsettings wrapping, though I'm not sure if that should be done using wrapGAppsHook or manually (as chromium does), and how it fits in with the binary electron wrapping (can they share one wrapper?).

Otherwise I would like to wrap up this PR, because any further improvements introduce big changes to how chromium is built.
