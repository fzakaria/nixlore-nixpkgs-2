From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Includes the necessary patches for the build in the 5.10 kernel
Date: Mon, 04 Jan 2021 13:42:57 +0000
Message-ID: <108285.r561028576@nixpkgs.nixlore.dev>
In-Reply-To: <108285@nixpkgs.nixlore.dev>
References: <108285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108285#pullrequestreview-561028576
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for taking this up! If I understand the upstream ticket, correctly the single patch is not sufficient to get full functionality. Fortunately, the changes for 5.10 support have already been added to their subversion repo.

I suggest picking these official patches instead of only the single one from the ticket description:

- https://www.virtualbox.org/changeset/87053/vbox
- https://www.virtualbox.org/changeset/87092/vbox
- https://www.virtualbox.org/changeset/87074/vbox
