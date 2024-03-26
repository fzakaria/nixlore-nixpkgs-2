From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macvim: 8.2.3455 -> 178
Date: Tue, 26 Mar 2024 01:59:24 +0000
Message-ID: <260094.c2019248968@nixpkgs.nixlore.dev>
In-Reply-To: <260094@nixpkgs.nixlore.dev>
References: <260094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260094#issuecomment-2019248968
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this fixes the perl configuration issue on aarch64-darwin. It fails later in the build process but I assume that's unrelated to this PR?

```
macvim-r178> xcode-select: error: tool 'xcodebuild' requires Xcode, but active developer directory '/Library/Developer/CommandLineTools' is a command line tools instance
```
