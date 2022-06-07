From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Tue, 07 Jun 2022 22:19:26 +0000
Message-ID: <172413.c1149229526@nixpkgs.nixlore.dev>
In-Reply-To: <172413@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#issuecomment-1149229526
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alrighty I've,

* rebased on `master`,
* removed redundant `mainProgram` definitions due to #176398, and
* moved all indentation changes to a 3rd commit which fixes indentation issues in the whole file.

@stigtsp, sorry if the indentation changes and the reshuffling of attributes made the commits harder to review. I have (what I think is generally a good) habit of making small fixes/improvements unrelated to the changes I want to make when I notice opportunities to do so. In many cases these changes are minor enough that they don't warrant a separate commit, or like in the case of reshuffling the attributes, I wouldn't bother to make those improvements if I had to put them all into a separate commit (since it's annoying to note them all down, and come back to them separately). 

So for changes like the shuffling of attributes, I usually lean towards including them, even if it makes the commit a little harder to review, since the alternative of in my case would be to just leave those changes off (which seems worse, at least to me, overall).

However, I agree with you that the indentation changes in particular definitely deserved a separate commit since the indentation errors are easy to find on correct on their own, and they made reviewing the other changes a lot more annoying.
