From: "khaledhosny" <khaledhosny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] harfbuzz: add patch for CVE-2023-25193
Date: Thu, 16 Feb 2023 19:54:05 +0000
Message-ID: <216513.c1433630548@nixpkgs.nixlore.dev>
In-Reply-To: <216513@nixpkgs.nixlore.dev>
References: <216513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216513#issuecomment-1433630548
X-GitHub-Login: khaledhosny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally I suggest updating to the latest release. HarfBuzz is API and ABI stable (major version is bumped based on how significant features are added not backward compatibility, 7.0.0 was planned to be 6.1.0 but felt it had enough new features to warrant a major version).
