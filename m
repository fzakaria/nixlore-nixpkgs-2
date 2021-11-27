From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Sat, 27 Nov 2021 04:28:00 +0000
Message-ID: <146467.c980499921@nixpkgs.nixlore.dev>
In-Reply-To: <146467@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#issuecomment-980499921
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move the other pam tests in to the pam subdirectory
and add a comment to the pam module above where the rules are declared to remind people to update the test|s after changing them

then i will merge this because we can always rework it since its a test and not user facing
