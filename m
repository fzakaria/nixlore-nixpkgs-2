From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve logging when running fetchUrl
Date: Sat, 15 Mar 2025 09:46:14 +0000
Message-ID: <156930.c2726397075@nixpkgs.nixlore.dev>
In-Reply-To: <156930@nixpkgs.nixlore.dev>
References: <156930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156930#issuecomment-2726397075
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some approaches I'm thinking about:

# Progress Bar

show the progress bar at time intervals, not sure if curl supports that natively.

# Detailed Stats

show the detailed stats at time intervals, same problem.
