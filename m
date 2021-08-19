From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diagrams: fix build
Date: Thu, 19 Aug 2021 02:19:30 +0000
Message-ID: <134734.c901557202@nixpkgs.nixlore.dev>
In-Reply-To: <134734@nixpkgs.nixlore.dev>
References: <134734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134734#issuecomment-901557202
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further consideration, should we be more defensive here, and just bump the spec to `<0.18.0` rather than any?

Upstream is potentially doing that. [see here](https://github.com/mingrammer/diagrams/pull/561/files#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R14).
