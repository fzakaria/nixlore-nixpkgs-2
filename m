From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20200923.3 -> 20210324.0
Date: Tue, 30 Mar 2021 17:37:29 +0000
Message-ID: <118022.r624534622@nixpkgs.nixlore.dev>
In-Reply-To: <118022@nixpkgs.nixlore.dev>
References: <118022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118022#pullrequestreview-624534622
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As with every abseil-cpp upgrade, this will break several package including or-tools since abseil-cpp does not have a stable API. We need to provide multiple versions, like #113796 (cc @acairncross).
