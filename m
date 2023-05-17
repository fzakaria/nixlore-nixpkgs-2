From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivictpp: init at 0.3.1
Date: Wed, 17 May 2023 23:24:50 +0000
Message-ID: <229909.c1552208047@nixpkgs.nixlore.dev>
In-Reply-To: <229909@nixpkgs.nixlore.dev>
References: <229909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229909#issuecomment-1552208047
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream released 0.3.1 since this PR was opened, which pulls in imgui. Imgui currently writes imgui.ini into the current working directory. I've opened a PR upstream to prevent that, and will update this PR if and when it's merged and a new version is released.
