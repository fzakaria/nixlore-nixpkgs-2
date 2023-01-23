From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-planner: 2.7 -> 3.0.5
Date: Mon, 23 Jan 2023 05:34:11 +0000
Message-ID: <159249.c1399829656@nixpkgs.nixlore.dev>
In-Reply-To: <159249@nixpkgs.nixlore.dev>
References: <159249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159249#issuecomment-1399829656
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as this is marked as broken for a while (due to libsoup3 migration both latest 2.x and 3.x won't build, some specific **old** versions like 3.0.5 and 3.0.6 do build because they don't depend on EDS but they contain serious bugs, e.g. todoist sync crashes and I have no interest in backporting fixes).
