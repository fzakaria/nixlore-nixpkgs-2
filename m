From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: 2.1 -> 2.1.90
Date: Sat, 04 Sep 2021 09:26:11 +0000
Message-ID: <135983.r746556411@nixpkgs.nixlore.dev>
In-Reply-To: <135983@nixpkgs.nixlore.dev>
References: <135983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135983#pullrequestreview-746556411
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure, this is probably a pre-release of 2.2. I cannot find any news about 2.1.90 from https://puszcza.gnu.org.ua/projects/rush/ and 2.1.90 doesn't have a release date yet from https://git.gnu.org.ua/rush.git/tree/NEWS.

For example, before they release 1.9, they will version it as 1.8.90, see [this](https://git.gnu.org.ua/rush.git/commit/?id=11abd4c01540ee38878e817de7130115c42e1b89). Similar example for 1.9.91 and 2.0, see [this](https://git.gnu.org.ua/rush.git/commit/?id=48b83df7c47c10754cef0df9411490d637b82676).

Otherwise, this upgrade builds for me, I am not familiar with this package so cannot test much, looks good to me so far, for example it will tell me `You do not have interactive login access to this machine.` when I execute `rush` without any configuration which I think is expected. `rush --version` prints the correct version.

https://user-images.githubusercontent.com/20080233/132089836-0c631dc4-d4fb-4623-ab82-cb2fc30a240a.png
