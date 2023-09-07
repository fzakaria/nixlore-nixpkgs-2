From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JUCE
Date: Thu, 07 Sep 2023 22:10:34 +0000
Message-ID: <252737.c1710827451@nixpkgs.nixlore.dev>
In-Reply-To: <252737@nixpkgs.nixlore.dev>
References: <252737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252737#issuecomment-1710827451
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment I haven't had much luck getting Projucer running without core dumping less than a minute in. I've been able to get the DemoRunner to run though and could add that.

At the moment it's just exposing `juce_lv2_helper`, `juce_vst3_helper` and the `juceaide`. A quick look looks like `juce_vst3_helper` allows you to create modules by running `juce_vst3_helper -create mymodule`.

Do you have a link to documentation on the library headers?
