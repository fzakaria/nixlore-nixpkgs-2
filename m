From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-functions-core-tools: build from source + update to 4.0.5413
Date: Mon, 02 Oct 2023 17:23:10 +0000
Message-ID: <258202.c1743443118@nixpkgs.nixlore.dev>
In-Reply-To: <258202@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202#issuecomment-1743443118
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `executables = [ "func" ]` to `buildDotnetModule`, cause currently _a lot_ of executables get created in `bin`
