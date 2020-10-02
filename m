From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.19.3 -> 1.20.1
Date: Fri, 02 Oct 2020 11:25:05 +0000
Message-ID: <98476.c702678900@nixpkgs.nixlore.dev>
In-Reply-To: <98476@nixpkgs.nixlore.dev>
References: <98476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98476#issuecomment-702678900
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.20 rc1 has a fix for https://github.com/matrix-org/synapse/issues/8220
without which logs are spammed with user directory errors. And crashing the user directory because a server sent an invalid display name.

That could count as a partial denial of service vulnerability 🤷
