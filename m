From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Jekyll site due to Nokogiri failures
Date: Mon, 29 Aug 2022 16:50:30 +0000
Message-ID: <185841.c1230570581@nixpkgs.nixlore.dev>
In-Reply-To: <185841@nixpkgs.nixlore.dev>
References: <185841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185841#issuecomment-1230570581
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try blowing away `Gemfile.lock` and then running `bundle install` again *after* making that change. You may have to add additional constraints in the `Gemfile` in order to get the versions to match your current situation.
