From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Sat, 24 Apr 2021 22:42:52 +0000
Message-ID: <120018.r644072329@nixpkgs.nixlore.dev>
In-Reply-To: <120018@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#pullrequestreview-644072329
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Tested on macOS via nixpkgs-review; confirmed a few basic commands run as expected against an existing yadm repo.

Thanks @blargg and @SuperSandro2000 

### Note on compatibility (mostly for visitors later)

After this bump, commands will start failing on "old" paths and printing a legacy path warning. Any cron-jobs/daemons/scripts/shell integrations you have that invoke yadm may break or misbehave once you update to this version until you upgrade/migrate your repo(s). I've opened #120569 to add a release note commenting on this.

_(Aside: if you're in this situation and found this PR and need quick access to your repo before upgrading it, it looks like there are flags to override the locations--exact flags needed may vary by command--ex: `yadm --yadm-data ~/.config/yadm status`)_

Reviewed-by: abathur <abathur@users.noreply.github.com>
