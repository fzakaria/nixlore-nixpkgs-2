From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: building suggests to adding "tools" to allowUnfreePredicate
Date: Sun, 21 May 2023 18:52:59 +0000
Message-ID: <233278.c1556258982@nixpkgs.nixlore.dev>
In-Reply-To: <233278@nixpkgs.nixlore.dev>
References: <233278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233278#issuecomment-1556258982
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting diffoscope eval leads to 9c4e43ab70c506875684619f30d6d16f093e87d5 being the first bad commit (CC @hadilq).
