From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 1.4.0 -> 1.4.3
Date: Thu, 05 May 2022 21:00:49 +0000
Message-ID: <171589.c1119041912@nixpkgs.nixlore.dev>
In-Reply-To: <171589@nixpkgs.nixlore.dev>
References: <171589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171589#issuecomment-1119041912
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`starship` fails to build on macos 10.15:

```
...
thread 'modules::git_status::tests::worktree_in_different_dir' panicked at 'assertion failed: `(left == right)`
  left: `Some("\u{1b}[1;31m[✘?]\u{1b}[0m ")`,
 right: `None`', src/modules/git_status.rs:979:9


failures:
    modules::git_metrics::tests::shows_added_lines
    modules::git_metrics::tests::shows_all_changes
    modules::git_metrics::tests::shows_all_if_only_nonzero_diffs_is_false
    modules::git_metrics::tests::shows_deleted_lines
    modules::git_status::tests::doesnt_show_ignored_file
    modules::git_status::tests::shows_added
    modules::git_status::tests::shows_ahead
    modules::git_status::tests::shows_ahead_with_count
    modules::git_status::tests::shows_behind
    modules::git_status::tests::shows_behind_with_count
    modules::git_status::tests::shows_conflicted
    modules::git_status::tests::shows_conflicted_with_count
    modules::git_status::tests::shows_deleted_file
    modules::git_status::tests::shows_deleted_file_with_count
    modules::git_status::tests::shows_diverged
    modules::git_status::tests::shows_diverged_with_count
    modules::git_status::tests::shows_modified
    modules::git_status::tests::shows_modified_with_count
    modules::git_status::tests::shows_renamed_and_modified_file
    modules::git_status::tests::shows_renamed_file
    modules::git_status::tests::shows_renamed_file_with_count
    modules::git_status::tests::shows_staged_and_modified_file
    modules::git_status::tests::shows_staged_file
    modules::git_status::tests::shows_staged_file_with_count
    modules::git_status::tests::shows_stashed
    modules::git_status::tests::shows_stashed_with_count
    modules::git_status::tests::shows_untracked_file
    modules::git_status::tests::shows_untracked_file_with_count
    modules::git_status::tests::shows_up_to_date_with_upstream
    modules::git_status::tests::worktree_in_different_dir
```

@ofborg build starship
