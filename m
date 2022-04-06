From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Wed, 06 Apr 2022 12:41:51 +0000
Message-ID: <108990.c1090223053@nixpkgs.nixlore.dev>
In-Reply-To: <108990@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#issuecomment-1090223053
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @AndersonTorres for your extensive review! I believe to have resolved all the issues you highlighted.

GitHub doesn't seem to allow me to comment directly on your question "Why is this line needed, if the line on installPhase copies the original one?" [Could not resolve to a node with the global id of 'MDE3OlB1bGxSZXF1ZXN0UmV2aWV3'.]. The answer is that because else the make phase fails (as alluded to in the comment of the build description). I wanted to keep the edits to the Makefile minimal, fixing the Makefile in this regard would also have been an option. Is it okay how it's done currently? :-)
