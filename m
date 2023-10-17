From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] garage_0_7: drop, garage_0_9: init at 0.9.0
Date: Tue, 17 Oct 2023 12:09:02 +0000
Message-ID: <260255.c1766286439@nixpkgs.nixlore.dev>
In-Reply-To: <260255@nixpkgs.nixlore.dev>
References: <260255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260255#issuecomment-1766286439
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree that this is a convention. The unversioned attribute points to a reasonable default.

But using garage 0.9 is a reasonable default for someone starting new. I'll update this PR to remove the default, and add some release notes to document this now needs to be set explicitly.
