From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Mon, 30 Oct 2023 09:09:02 +0000
Message-ID: <224611.c1784766436@nixpkgs.nixlore.dev>
In-Reply-To: <224611@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#issuecomment-1784766436
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think this is back on track. I did:

- A minor simplification of the properties rendering logic.
- Moved release notes to 23.11
- Checked that the log dir formatting is unfortunately still necessary -- see https://github.com/apache/kafka/pull/11549 for the fix which sadly hasn't landed. :cry:

I would appreciate a review from someone outside of my org. :)
