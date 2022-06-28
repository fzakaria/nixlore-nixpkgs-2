From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Tue, 28 Jun 2022 13:19:07 +0000
Message-ID: <179375.c1168714533@nixpkgs.nixlore.dev>
In-Reply-To: <179375@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#issuecomment-1168714533
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a backend variable to add backends when needed. Please let me know if there is a better way to do this as passing it to the `propagatedBuildInputs` is kinda wrong I feel like.
