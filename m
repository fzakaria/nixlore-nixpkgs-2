From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/github-runner: Improve `tokenFile` docs
Date: Thu, 23 Feb 2023 11:08:25 +0000
Message-ID: <217827.c1441570805@nixpkgs.nixlore.dev>
In-Reply-To: <217827@nixpkgs.nixlore.dev>
References: <217827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217827#issuecomment-1441570805
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and this also fixes the description for fine-grained PATs, which stated that you need “Administration” read and write permission, but actually they “made it finer” so now there’s a specific permission for configuring the runner.
