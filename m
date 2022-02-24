From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Thu, 24 Feb 2022 12:26:59 +0000
Message-ID: <161596.c1049809160@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#issuecomment-1049809160
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I add `die` to `preCheck`, `/build/source` still exists. So it seems to be removed somewhere in the `checkPhase`. **Edit:** right, it must be there since tests are actually run from source (they are not installed due to `pythonRemoveTestsDir`).
