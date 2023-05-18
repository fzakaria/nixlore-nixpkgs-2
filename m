From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Thu, 18 May 2023 15:03:37 +0000
Message-ID: <231483.c1553199880@nixpkgs.nixlore.dev>
In-Reply-To: <231483@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#issuecomment-1553199880
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we maybe derive the contents of deps.json from pubspec.lock if it's present? Not that it would be too much of an inconvenience to update both files.

The JSON dependency list is used purely during evaluation, so this is not possible without import-from-derivation. When IFD acceptable, it can be enabled by setting `autoDepsList` to `true`.
