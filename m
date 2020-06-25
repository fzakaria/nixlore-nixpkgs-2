From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskonaut: init at 0.3.0
Date: Thu, 25 Jun 2020 13:32:35 +0000
Message-ID: <91460.c649543458@nixpkgs.nixlore.dev>
In-Reply-To: <91460@nixpkgs.nixlore.dev>
References: <91460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91460#issuecomment-649543458
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I should say that no tests are failing on my computer:
> 
> 
> 
>          Running target/x86_64-unknown-linux-gnu/release/deps/diskonaut-40e8cbd4e97b6b1c
> 
>     
> 
>     running 37 tests
> 
>     test tests::cases::ui::cant_delete_file_with_term_too_small ... ok
> 
>     test tests::cases::ui::clear_selection_when_moving_off_screen_edges ... ok
> 
>     test tests::cases::ui::delete_file ... ok
> 
>     test tests::cases::ui::delete_file_press_n ... ok
> 
>     test tests::cases::ui::delete_folder ... ok
> 
>     test tests::cases::ui::delete_folder_small_window ... ok
> 
>     test tests::cases::ui::cannot_move_into_small_files ... ok
> 
>     test tests::cases::ui::delete_folder_with_multiple_children ... ok
> 
>     test tests::cases::ui::empty_folder ... ok
> 
>     test tests::cases::ui::eleven_files ... ok
> 
>     test tests::cases::ui::enter_folder ... ok
> 
>     test tests::cases::ui::enter_folder_medium_width ... ok
> 
>     test tests::cases::ui::enter_folder_small_width ... ok
> 
>     test tests::cases::ui::files_with_size_zero ... ok
> 
>     test tests::cases::ui::medium_width ... ok
> 
>     test tests::cases::ui::esc_to_go_up ... ok
> 
>     test tests::cases::ui::move_down_and_enter_folder ... ok
> 
>     test tests::cases::ui::move_left_and_enter_folder ... ok
> 
>     test tests::cases::ui::minimum_tile_sides ... ok
> 
>     test tests::cases::ui::move_right_and_enter_folder ... ok
> 
>     test tests::cases::ui::move_up_and_enter_folder ... ok
> 
>     test tests::cases::ui::noop_when_entering_file ... ok
> 
>     test tests::cases::ui::permission_denied_when_deleting ... ok
> 
>     test tests::cases::ui::pressing_delete_with_no_selected_tile ... ok
> 
>     test tests::cases::ui::noop_when_pressing_esc_at_base_folder ... ok
> 
>     test tests::cases::ui::small_files_with_x_as_zero ... ok
> 
>     test tests::cases::ui::small_files ... ok
> 
>     test tests::cases::ui::small_width ... ok
> 
>     test tests::cases::ui::small_width_long_folder_name ... ok
> 
>     test tests::cases::ui::too_small_height ... ok
> 
>     test tests::cases::ui::too_small_width_five ... ok
> 
>     test tests::cases::ui::too_small_width_four ... ok
> 
>     test tests::cases::ui::too_small_width_one ... ok
> 
>     test tests::cases::ui::too_small_width_three ... ok
> 
>     test tests::cases::ui::too_small_width_two ... ok
> 
>     test tests::cases::ui::two_large_files_one_small_file ... ok
> 
>     test tests::cases::ui::small_files_with_y_as_zero ... ok
> 
>     
> 
>     test result: ok. 37 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
> 
> 

Ah. Interesting 🤔 I guess I’ll try `nixpkgs-review` and see if that works.
